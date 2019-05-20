From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Mon, 20 May 2019 10:58:28 +0000
Message-ID: <61724.c493938496@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-493938496
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're missing the `i3` argument. 

By default, `i3Support` is `false` and `i3` is null. Within the buildInputs expression in the polybar package, there's this:

`(if i3Support then i3 else null)`

... which means that if `i3Support` is true, then the value of `i3` becomes a build input. However, since `i3` is null by default, if you don't specify it when specifying `i3Support` then the expression above evaluates to null (`if true then null else null`). This of course leads to a lack of i3 support in polybar.
