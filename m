From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passff-host: incorrect location for Firefox native messaging host manifest
Date: Sat, 28 Mar 2020 09:29:25 +0000
Message-ID: <73090.c605418869@nixpkgs.nixlore.dev>
In-Reply-To: <73090@nixpkgs.nixlore.dev>
References: <73090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73090#issuecomment-605418869
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also running into this issue. Installing with `nix-env` did not appear to change anything. I don't understand how the wiring between firefox wrapper and passff-host works, and how Firefox is supposed to discover the manifest file by finding one of these paths:

```
/nix/store/[...]-passff-host-1.2.1/share/passff-host/passff.json
/nix/store/[...]-passff-host-1.2.1/lib/mozilla/native-messaging-hosts/passff.json
/nix/store/[...]-user-environment/lib/mozilla/native-messaging-hosts/passff.json
```
