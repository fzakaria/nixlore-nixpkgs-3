From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modex: add modex analysis tool package
Date: Thu, 26 Oct 2017 09:25:09 +0000
Message-ID: <30571.c339606408@nixpkgs.nixlore.dev>
In-Reply-To: <30571@nixpkgs.nixlore.dev>
References: <30571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30571#issuecomment-339606408
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The primary application of the term "free" from the Nixpkg perspective appears to be the concern over violation of the copyright holder's rights if the package is distributed in source or binary form via the nix channels

Respectfully I disagree. To me, it's quite clear when the description of the attribute mentions "free software", it's referring to https://www.gnu.org/philosophy/free-sw.en.html. And as such, if anything doesn't meet these criteria, they must be `unfree`. But rather than debate on our interpretations of what `stdenv.lib.licenses.free` actually allows, I feel like we should just ask someone from the Nix team to clarify. And if anyone knows the answer, it's probably someone like @edolstra or @rbvermaa.

I will say though, that if modex is allowed under `stdenv.lib.licenses.free`, then at the least the description for `stdenv.lib.licenses.free` should be changed to not mention "free software", as it's misleading.

> By marking the modex package as "unfree", it also requires the user to enable unfree packages in order to install it

Yeah so I'd consider this a feature. I think what you're saying though, is that your issue is that you want to be able to use modex without enabling `allowUnfree`, because even though modex isn't fully free, it's not completely restrictive like most nonfree software and still gives you a lot of rights, and gives access to the source code. My issue though is that I don't want nonfree software without enabling `allowUnfree`. I think a potential middle ground here would be to have a new option for licenses such as this? For example, `allowUnfreeEducational` which would only enable a new class of `unfreeEducational` licenses such as this one, or something? (I don't know if that would be accepted though even if you agree to it. :confused:)

> I agree that free and open are both distinct terms

FYI I wasn't really making or stressing this point, I don't think it's really relevant to this discussion anyhow. I just meant to say that "free software" is practically synonymous with "open source", to be able to make the point that modex is neither "free software" nor "open source".
