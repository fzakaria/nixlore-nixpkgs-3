From: "DCPRevere" <DCPRevere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heroku CLI is deprecated and now non-functioning
Date: Mon, 17 Jul 2017 14:44:13 +0000
Message-ID: <27447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27447
X-GitHub-Login: DCPRevere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The Heroku CLI is returning HTTP 410 in response to login attempts, preventing all use of the Heroku platform.
This is inline with their deprecation notice here: https://devcenter.heroku.com/changelog-items/1147
A WIP PR for this can be found here: https://github.com/NixOS/nixpkgs/pull/25983

### Steps to reproduce
Add heroku to your installed packages.
```
> heroku --version
heroku-toolbelt/3.43.16 (x86_64-linux) ruby/2.3.3
heroku-cli/dev (linux-amd64) go1.7.4 ?
You have no installed plugins.
```
The presence of `ruby/2.3.3` indicates that we are using the legacy client.
```
> heroku login
Enter your Heroku credentials.
Email: <REDACTED>
Password (typing will be hidden): 
 ▸    HTTP Error: https://api.heroku.com/login 410 Gone
 ▸    Invalid response from API.
 ▸    HTTP 410
 ▸    {<REDACTED>}
 ▸    
 ▸    Are you behind a proxy?
 ▸    https://devcenter.heroku.com/articles/using-the-cli#using-an-http-proxy
```
## Technical details

- System: 17.03.1203.58e227052d (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03.1203.58e227052d"
- Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27447
