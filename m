From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: better tor config
Date: Wed, 04 Oct 2017 13:35:01 +0000
Message-ID: <28338.c334156806@nixpkgs.nixlore.dev>
In-Reply-To: <28338@nixpkgs.nixlore.dev>
References: <28338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28338#issuecomment-334156806
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should have been in the release notes as a backwards incompatibility. When updating my Tor relay today from 17.03 to 17.09 I got
```
error: The option `services.tor.relay.role' is used but not defined.
```

Wasn't difficult to fix by adding a `role = "relay"` to my configuration but it took me by surprise.
