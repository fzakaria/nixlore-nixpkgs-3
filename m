From: "andymandias" <andymandias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Little Printing/CUPS Documentation for Configuration as a Print Server
Date: Fri, 17 Mar 2017 19:48:30 +0000
Message-ID: <23993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23993
X-GitHub-Login: andymandias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Printing/CUPS documentation for configuration as a print server is opaque for novice users.

The ~official documentation on printing I've found consist of:

https://nixos.org/wiki/Printers
https://nixos.org/nixos/options.html#printing

The most useful unofficial documentation I found was issue https://github.com/NixOS/nixpkgs/issues/13901.

The avahi options options required for sharing printers in particular were not readily apparent as a novice user.  Adding a note for print sharing configuration settings such as

<pre>
networking = {
 firewall = {
   enable = true;
   allowedTCPPorts = [ 631 ];
   allowedUDPPorts = [ 631 ];
 };
};

services = {
 printing.enable = true;
 printing.browsing = true;
 printing.defaultShared = true;

 avahi.enable = true;
 avahi.publish.enable = true;
 avahi.publish.userServices = true;
}
</pre>

would be helpful.  If `userServices` is not set as `true` - the option I originally neglected to set - then the problem shows up in `journalctl` as `DNS-SD registration of "<Printer Name>" failed: Not permitted`.

Additionally, I have not been able to get the web interface working (when trying to access it from another computer on the local network) without adding this option

<pre>
      printing.extraConf = ''
        &lt;Location /&gt;
          Order allow,deny
          Allow @LOCAL
        &lt;/Location&gt;
        &lt;Location /admin&gt;
          Order allow,deny
          Allow @LOCAL
        &lt;/Location&gt;
        &lt;Location /admin/conf&gt;
          AuthType Default
          Require user @SYSTEM
          Order allow,deny
          Allow @LOCAL
        &lt;/Location&gt;
      '';
</pre>

which may not be immediately obvious to users who are not already familiar with CUPS.  If there is a more Nix-like method to achieve the same result, I have not found it.

And, in NixOS-16.09 at least, the `/etc/cups/ssl/` directory is not automatically created, preventing the creation of ssl certificate for CUPS use (preventing administration via the web interface, and connection with macOS CUPS client).  This manifests in `journalctl` as `Unable to encrypt connection: Unable to create server credentials`.  I think this may no longer necessary in NixOS-17.03+, as I cannot seem to reproduce the issue now that I've changed my channel to the unstable branch (and having one time manually created `/etc/cups/ssl/`).  If it's not meant to be created automatically, then some note of it would be helpful in the documentation.

## Technical details

* System: 17.09pre102667.2839b10 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: "17.09pre102667.2839b10"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23993
