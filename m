From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When logged in with GDM, some e-mail clients cannot connect to e-mail servers
Date: Sun, 28 May 2017 12:48:07 +0000
Message-ID: <26178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26178
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When logged in with GDM while having `/system/proxy/mode='auto'` in `dconf`, something wrong happens.

In my main user account, when i log into a GNOME 3 session using GDM display manger, Evolution and Geary e-mail clients cannot refresh the inboxes and cannot send messages. Evolution shows small interrogation mark (`?`) in front of the account names in the left panel (where it normally shows pairs of small left and right arrows). Trying to send an e-mail message with Evolution results in an "Unknown error on connect" message. Thunderbird seems to work fine, though.

If i set LightDM as the display manager, Evolution and Geary work fine.

I created a fresh user account to debug this issue, but from a new account Evolution worked fine even if i logged in with GDM (but first i had to log in with LightDM once, see #19164).

I managed to reproduce the issue with Evolution in a fresh account by creating there `~/.config/dconf/user` with a key-value pair `/system/proxy/mode='auto'`.

### Steps to reproduce

1. Configure NixOS to use GDM as display manager.

2. Boot NixOS.

3. Log in from a console.

4. Optionally, `rm ~/.config/dconf/user`.

5. Set the value of `/system/proxy/mode` to `'auto'` in `dconf`:
  ```sh
  dconf write /system/proxy/mode "'auto'"
  ```
6. Log in graphically with GDM and try to set up an email account in Evolution or to use an existing one.

## Technical details

* NixOS: `17.03.1203.58e227052d`
* Nix version: `1.11.8`
* Nixpkgs version: `17.03.1203.58e227052d`
* Sandboxing enabled: `build-use-sandbox = false`

*Updated 2017-06-11*.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26178
