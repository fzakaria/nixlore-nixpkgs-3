From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Install gsettings schemas
Date: Thu, 17 Jan 2019 12:47:25 +0000
Message-ID: <54083.c455160182@nixpkgs.nixlore.dev>
In-Reply-To: <54083@nixpkgs.nixlore.dev>
References: <54083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083#issuecomment-455160182
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, I already wrote the introspection code #33277 (comment), we only need to replace --references with --requisites and we can just wrap dconf-editor with it. GLib will resolve the conflicts automatically, since it basically traverses a linked list until it finds the required schema. Only disadvantage is the performance.

Nice, that would be a better solution (at least if the performance is okay) :+1:. As you said, it's not a very common pattern (though not having access to through `dconf-editor` is a bit jarring, especially for new users I'd imagine).

I'll close this in favor of your suggested solution.
