From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Wed, 11 Sep 2019 03:34:23 +0000
Message-ID: <65399.c530205251@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-530205251
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @bjornfor was correct that the `melt` executable is not properly wrapped, as I was able to follow the suggestion at his link and end up with a better-looking wrapper. However, it turns out this was not the cause of the error I saw. `kdenlive` caches paths for an `MLT profiles folder` and a `Melt path` under `Settings -> Configure Kdenlive -> Environment`. If you clear these out, it will discover the right paths and populate the GUI elements. I'm working on a patch to get us out of that hole.
