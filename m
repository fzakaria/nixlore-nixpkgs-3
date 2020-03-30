From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not invoke wrapProgram directly, make a wrapProgramsHook
Date: Mon, 30 Mar 2020 17:27:57 +0000
Message-ID: <78792.c606135088@nixpkgs.nixlore.dev>
In-Reply-To: <78792@nixpkgs.nixlore.dev>
References: <78792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78792#issuecomment-606135088
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl wouldn't such a patching based approach likely be more complex than just generating things properly in the first place?

From what I can tell, the proposed alternative is to set wrapper arguments via `makeWrapperArgs` for python, Qt and Gtk applications and use old style `makeWrapper` for the rest. And there will be some exceptions, because `makeWrapperArgs` is not very flexible. And, any mixing of `makeWrapperArgs` and `makeWrapper` or multiple application of `makeWrapper` will still produce a double wrapping. So, as you can see, in this case there is also quite a bit of complexity, and the worst part is that it is pushed onto the maintainers.

> unless...you make the wrapper execute based on some sort of easy to modify description file.

Wrappers should not read or parse any descriptions to not hinder the runtime performance. But, yes, they will need to be generated from a machine-readable manifest.
