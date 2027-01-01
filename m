From: "Colecf" <Colecf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/buildFHSEnv: /etc/localtime symlink to /.host-etc/localtime hides the zone name, so Java falls back to GMT
Date: Fri, 01 Jan 2027 04:54:59 +0000
Message-ID: <610050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610050
X-GitHub-Login: Colecf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101045459.Xwcy7p7kcwZNr7AdRO9YpXHhuR3WCs3Wqy3G6fbeE_w@z>

### Nixpkgs version

Please select a version.

### Describe the bug

When running a java-based game (runescape) via appimage-run, the game uses the GMT timezone instead of PST. This is because [openjdk reads the value of the `/etc/localtime` symlink to get the time zone name](https://github.com/openjdk/jdk/blob/22a5f8e8717cbd0f6b1941c4f58e48b7498dc87a/src/java.base/unix/native/libjava/TimeZone_md.c#L271), and with appimage-run, [the symlink is to `/.host-etc/localtime` instead of `zoneinfo/America/Los_Angeles`.](https://github.com/NixOS/nixpkgs/blob/dc44b4534e69d88c54d6d23012a2a350b21dba7e/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L233). If it fails to read the symlink, it will fall back to reading `/usr/share/zoneinfo`, but that is also not present in the FHS environment, instead, it sets up `/etc/zoneinfo`. Changing either the `localtime` symlink or the `zoneinfo` directory location could fix this problem.

The fact that `/etc/localtime` is a symlink containing the timezone name is a documented feature, according to `man localtime`:
```
The  /etc/localtime file configures the system-wide timezone of the local system that is used by applications
for presentation to the user. It should be an absolute or relative symbolic link pointing to /etc/zoneinfo/,
followed by a timezone identifier such as "Europe/Berlin" or "Etc/UTC". The resulting link should lead  to
the  corresponding bbinary tzfile(5) timezone data for the configured timezone.

Because the timezone identifier is extracted from the symlink target name of /etc/localtime, this file may
not be a normal file or hardlink.
```
### Steps to reproduce
```nix
# fhs.nix
let pkgs = import <nixpkgs> {}; in
pkgs.buildFHSEnv {
  name = "tz-test";
  targetPkgs = p: [ p.jdk17_headless p.strace ];
  runScript = "bash";
}
```
```java
// Tz.java
public class Tz {
  public static void main(String[] a) {
    System.out.println(java.util.TimeZone.getDefault().getID() + " " + java.time.ZonedDateTime.now());
  }
}
```
```console
$ readlink /etc/localtime        # host
/etc/zoneinfo/America/Los_Angeles
$ nix-shell -p jdk17_headless --run 'java Tz.java'        # host, good result
America/Los_Angeles 2026-12-31T19:36:28.178762322-08:00[America/Los_Angeles]

$ $(nix-build fhs.nix)/bin/tz-test
$ readlink /etc/localtime
/.host-etc/localtime
$ ls /usr/share/zoneinfo
ls: cannot access '/usr/share/zoneinfo': No such file or directory
$ java Tz.java   # bad result
GMT 2027-01-01T04:01:30.083647317Z[GMT]
```
### Expected behaviour

We see the correct timezone even under appimage-run / buildFHSEnv.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

An LLM was used for a lot of the debugging here, but I have written most of this bug report by hand.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 26.11 (Zokor), 26.11.20261212.ff8c166`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/plv709pf2qpqbqbzs22ymisasyxryy4k-source`

### Notify maintainers

This bug was introduced in https://github.com/NixOS/nixpkgs/pull/273068 , which introduced the `/.host-etc/...` directory. cc @tejing1.

The `host-etc` behavior was also expanded on in https://github.com/NixOS/nixpkgs/pull/274651, cc @K900.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610050
