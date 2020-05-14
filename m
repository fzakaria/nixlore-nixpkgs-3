From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils: customize accepts alternate {g}vimExecutable value
Date: Thu, 14 May 2020 11:52:13 +0000
Message-ID: <87639.c628583006@nixpkgs.nixlore.dev>
In-Reply-To: <87639@nixpkgs.nixlore.dev>
References: <87639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87639#issuecomment-628583006
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it would be best to just have an array with `executablesToWrap ? [ "vim" "gvim" ]`. This would also future proof against other editors which make have different name, but support vim plugins/configuration.

If you then make that silently ignore the case where the executable is not present and default to `[ "vim" "gvim" "nvim" "mvim" ]` that would also cover my suggestion and work without configuration most of the times.

If we wanted to get fancy, we could also add a `vimExecutables` passthru to the different vims, but that is probably overkill.
