From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security-wrappers: default owner/group
Date: Sat, 12 Jun 2021 20:40:22 +0000
Message-ID: <23217.c860105978@nixpkgs.nixlore.dev>
In-Reply-To: <23217@nixpkgs.nixlore.dev>
References: <23217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23217#issuecomment-860105978
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the process of improving the `security.wrappers` module and came upon this. Can we discuss a better default? The current behavior is surprising and also it's not clear what the motivations are.

Why are `nobody:nogroup` being used here? I think that using them outside of the original motivation (mapping uid/gid in nfs) is a misappropriation and a security concern. There is already an issue tracking their removal: https://github.com/NixOS/nixpkgs/issues/55370
