From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: customize accepts alternate {g}vimExecutable value
Date: Tue, 12 May 2020 21:27:00 +0000
Message-ID: <87639.c627607520@nixpkgs.nixlore.dev>
In-Reply-To: <87639@nixpkgs.nixlore.dev>
References: <87639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87639#issuecomment-627607520
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see two alternative options:

The most expressiveway to model this would be a mapping from input name to output name (deprecating `vimExecutableName` and `gvimExecutableName`). This would default to

```nix
wrapperMapping = {
    "vim" = "my-custom-vim-executable-name";
    "gvim" = "gvim";
}
```

The simplest way to do it would be to just always wrap `mvim` if it exists. We could also add an additional `mvimExecutableName` or just let the user use `gvimExecutableName` for that purpose. I'd argue the renaming functionality should not have been added in the first place anyway.

Those are the two ends of the complexity spectrum, with your solution living somewhere in the middle. I think I'd favor the simplest option, configuring vim is already complicated enough.
