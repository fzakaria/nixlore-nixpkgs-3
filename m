From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postman: 7.0.7 -> 7.6.0
Date: Thu, 05 Sep 2019 16:46:18 +0000
Message-ID: <67115.c528456573@nixpkgs.nixlore.dev>
In-Reply-To: <67115@nixpkgs.nixlore.dev>
References: <67115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67115#issuecomment-528456573
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to add various libs to `buildInputs` for the application to be properly wrapped.
> Else, when you launch a file chooser within the app, it will crash with " No GSettings schemas are installed on the system". Note that's in pure environments.
> 
> Perhaps add `libPath` to `buildInputs`.

Moving everything into `buildInputs` and constructing `libPath` off of that was one method I found worked well.
I wasn't sure how to otherwise add `libPath` to `buildInputs` without duplicating dependency references.

When attempting to remove `libPath` and utilize `autoPatchelfHook`, I get no abnormal build output, but the application dumps core before launching.

@worldofpeace Given the strange behavior when I try to use `autoPatchelfHook` and so on, do you have any thoughts on how the expression looks right now?
