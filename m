From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: advise against overriding whole phases
Date: Sun, 04 Jun 2017 23:21:03 +0000
Message-ID: <26345.c306074204@nixpkgs.nixlore.dev>
In-Reply-To: <26345@nixpkgs.nixlore.dev>
References: <26345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26345#issuecomment-306074204
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, changing preFixupPhases adds a new phase between installPhase and fixupPhase, whether they're overwritten or not (it's different from a *Hook).

@dezgeg Oh, I understand now. Yes, I think that would be the most appropriate solution for the Qt 5 setup hooks. And I agree that although this may break packages that set `phases = ...`, generally one should not do that unless one understands very very well what one is doing!
