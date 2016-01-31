From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver.displayManager: lightdm as default
Date: Sun, 31 Jan 2016 07:26:46 +0000
Message-ID: <12690.c177421691@nixpkgs.nixlore.dev>
In-Reply-To: <12690@nixpkgs.nixlore.dev>
References: <12690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12690#issuecomment-177421691
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **enum**: Logically we do have an enum here, as exactly one of the option needs to be chosen (if X is enabled). Maybe make `services.xserver.displayManager.enable` the enum? ...althoug we're used to `enable` being a boolean. Anyway, that issue is mostly orthogonal to this PR.
- **closure**: on closure-size, lightdm + the (default) gtk3 greeter have 166 MB of closure (slim has 48 MB). Most of the paths will be present in any system with X, I believe. For SDDM comparison, gtk3 certainly seems lighter than Qt5 ATM. (The values on the closure-size branch should be closer to our long-term values. The default isn't something to be flipped lightly.)
- **choosing the default**: Size of closure certainly is a valid argument but it's not the only one, I think. IMHO ease of use is rather important, and I've seen lots of people that had no idea how to switch sessions when seeing slim.
