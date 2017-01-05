From: "sunnystormy" <sunnystormy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lmms-1.1.90 crashes after reinstall
Date: Thu, 05 Jan 2017 06:00:02 +0000
Message-ID: <21668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21668
X-GitHub-Login: sunnystormy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I receive the following when I try to run lmms:

`Notice: could not set realtime priority.
VST sync support disabled in your configuration
"Cannot load library /nix/store/hw0n3wmnxbrqk9xqqxaliy5v6d65p865-lmms-1.1.90/lib/lmms/ladspa/sifter_1210.so: (/nix/store/hw0n3wmnxbrqk9xqqxaliy5v6d65p865-lmms-1.1.90/lib/lmms/ladspa/sifter_1210.so: undefined symbol: q_sort)" 
Segmentation fault
`


### Steps to reproduce
Download lmms, then attempt to re-install it again. Try running it afterwards. That's what caused this error for me.


## Technical details

* System: 16.09
* Nix version: 1.11.4
* Nixpkgs version: "16.09.1423.b0539b9"

----UPDATE----
After removing the 'lmms' directory lmms places inside of your home directory, I was able to reinstall the application and get it to work. I'm going to post this issue on the LMMS github page and link this ticket. This is clearly an issue related to their code. Ticket opened here: https://github.com/LMMS/lmms/issues/3209

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21668
