From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Sat, 25 Aug 2018 10:55:15 +0000
Message-ID: <39329.c415961057@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-415961057
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to get this ready now - shouldn't take long, mainly adapt to systemd 239 and test.

Before proceeding we still need to address concerns about breaking existing configs, see discussion above. In the worst case, servers using initrd networking could become unreachable after update. 

I see two options: 

1. accept this breakage and document it in the release notes
2. make this change conditional on `stateVersion` - safer but leads to uglier code. (@oxij mentioned a `configVersion` mechanism but I don't think that has been implemented yet)

How should be proceed here?
