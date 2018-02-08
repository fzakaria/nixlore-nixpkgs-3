From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pybase64: init at 0.2.1
Date: Thu, 08 Feb 2018 09:11:42 +0000
Message-ID: <34589.c364048213@nixpkgs.nixlore.dev>
In-Reply-To: <34589@nixpkgs.nixlore.dev>
References: <34589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34589#issuecomment-364048213
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you elaborate, please?
We use tools like hackage2nix and node2nix in nixpkgs to generate derivations. The thing is: such applicatiojs pin their dependencies explicitly, so we’d either have to patch and test such applications whenever we bump a python library or we work around this issue by generating package sets for bigger applications (which actually happens with several nodejs and ruby applications)

> On 8. Feb 2018, at 9:36 AM, Robert Schütz <notifications@github.com> wrote:
>
> I think the best solution would be to just disable tests completely. Even when up-/downgrading pytest, I have to disable about half of the tests.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
