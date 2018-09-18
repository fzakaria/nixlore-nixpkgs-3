From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `javax.smartcardio` in zulu broken due to hardcoded libpcsclite.so path
Date: Tue, 18 Sep 2018 15:35:33 +0000
Message-ID: <46840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46840
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to use `javax.smartcardio` with `zulu` fails which seems to be caused by the fact, that the paths to the pcsclite shared-objects are hardcoded.

### Steps to reproduce

1. Enable pcscd systemwide in `configuration.nix` and `nixos-rebuild switch`:
```
services.pcscd.enable = true;
services.pcscd.plugins = [ pkgs.pcsc-cyberjack ];
```
2. Check, whether the card reader itself is detected properly:
```
$ nix-shell --pure --packages pcsctools --run "pcsc_scan"
PC/SC device scanner
V 1.4.25 (c) 2001-2011, Ludovic Rousseau <ludovic.rousseau@free.fr>
Compiled with PC/SC lite version: 1.8.23
Using reader plug'n play mechanism
Scanning present readers...
0: REINER SCT cyberJack pp_a (2362361144) 00 00

Tue Sep 18 17:06:19 2018
Reader 0: REINER SCT cyberJack pp_a (2362361144) 00 00
```
3.
```
mkdir -p ~/DemoBug/
cd ~/DemoBug
```
4. Create `DemoBug.java`:
```Java
import java.util.List;
import javax.smartcardio.CardTerminal;
import javax.smartcardio.CardTerminals;
import javax.smartcardio.TerminalFactory;

public class DemoBug {

    public static void main(String[] args) {
        try {
            getReaders();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }    

    public static void getReaders() throws Exception {
        try {
            TerminalFactory fac = TerminalFactory.getDefault();
            CardTerminals terminals = fac.terminals();
            List<CardTerminal> list = terminals.list();
            if (list != null) {
                System.out.println("Number of terminals: " + list.size());
            } else {
                System.out.println("List is null.");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }    
}
```
Java-Snippet based on example code from [JDK-8026326](https://bugs.openjdk.java.net/browse/JDK-8026326)

5. Build it
```
nix-shell --pure --packages zulu8 --run "javac DemoBug.java"
```
6. Run it
```
nix-shell --pure --packages zulu8 strace --run "strace -e stat,open -f -o DemoBug.out java DemoBug"
```
7. Analyze it:
```
grep '("/' DemoBug.out | cut -d\" -f2 | sort | uniq | grep ".so$"
```
**Result:**
```
/nix/store/h50vw4hcsq2jk843lzf20cdri8ffa8g7-zulu-8.21.0.1/jre/lib/amd64/libawt_xawt.so
/nix/store/h50vw4hcsq2jk843lzf20cdri8ffa8g7-zulu-8.21.0.1/jre/lib/amd64/libj2pcsc.so
/nix/store/h50vw4hcsq2jk843lzf20cdri8ffa8g7-zulu-8.21.0.1/jre/lib/amd64/libsunec.so
/nix/store/h50vw4hcsq2jk843lzf20cdri8ffa8g7-zulu-8.21.0.1/jre/lib/amd64/libzip.so
/nix/store/h50vw4hcsq2jk843lzf20cdri8ffa8g7-zulu-8.21.0.1/jre/lib/amd64/server/libjvm.so
/nix/store/h50vw4hcsq2jk843lzf20cdri8ffa8g7-zulu-8.21.0.1/jre/lib/amd64/xawt/libmawt.so
/nix/store/h50vw4hcsq2jk843lzf20cdri8ffa8g7-zulu-8.21.0.1/jre/lib/ext/amd64/libsunec.so
/nix/store/h50vw4hcsq2jk843lzf20cdri8ffa8g7-zulu-8.21.0.1/jre/lib/ext/libsunec.so
/usr/lib64/libpcsclite.so
/usr/local/lib64/libpcsclite.so
```
Dissecting `zulu-8.21.0.1` showed, that the paths `/usr/lib64/libpcsclite.so` and `/usr/local/lib64/libpcsclite.so` are defined in `/nix/store/h50vw4hcsq2jk843lzf20cdri8ffa8g7-zulu-8.21.0.1/jre/lib/rt.jar`, which again contains `sun/security/smartcardio/PlatformPCSC.class` where those paths are coming from:
```
$ strings /tmp/rt.jar/rt/sun/security/smartcardio/PlatformPCSC.class | grep libpcsclite.so                 
/usr/$LIBISA/libpcsclite.so
!/usr/local/$LIBISA/libpcsclite.so
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - host os: `Linux 4.14.67, NixOS, 18.03.133231.01f5e794913 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133231.01f5e794913, unstable-19.03pre152634.218ce4de508"`
 - channels(eliasp): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46840
