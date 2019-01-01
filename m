From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prosody stores passwords in plain text
Date: Tue, 01 Jan 2019 01:12:21 +0000
Message-ID: <53134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53134
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The prosody module does not have an option to set the `authentication` config. Prosody stores passwords in plain text by default. 
An option for the `authentication` config should be added with default value `"internal_hashed"`.

To work around this, I added
```
extraConfig = ''
  authentication = "internal_hashed"
'';
```
to my config

### Steps to reproduce

Set up prosody, register, check the user file in the data path. It will contain the password in plain text.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53134
