From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-keyring module not unlocking login keyring on Plasma
Date: Tue, 05 May 2020 05:47:40 +0000
Message-ID: <86884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86884
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When I first attempted to use login keyring, I received the following error:
```
Unlock Keyring: 
Enter password to unlock: 
An application wants access to the keyring 'Default keyring', but it is locked.
```
The module does not create a login keyring by default, so I deleted the "Default keyring" that was created the first time I added a password to the keyring. Now every time I log in, I have to enter my password into a popup:
```
Unlock Login Keyring: 
Enter password to unlock your login keyring: 
The login keyring did not get unlocked when you logged into your computer.
```

**To Reproduce**
Steps to reproduce the behavior:
1.  `services.gnome3.gnome-keyring.enable = true;`
2.  Log into kde plasma

**Expected behavior**
The login keyring is created upon enabling the module and the login keyring is logged into by default. 

** Fix **
Creating a login keyring and adding the following fixes the issue:

```
security.pam.services.sddm.enableGnomeKeyring = true;
```

## CC: ##
@worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86884
