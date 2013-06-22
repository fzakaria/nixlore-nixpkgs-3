From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Sat, 22 Jun 2013 05:05:09 +0000
Message-ID: <649.c19851315@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-19851315
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@craff: then main reason why mesa is split is the size of the closure. I described the sizes within the file. Note that many people _never_ need the drivers (e.g. using proprietary libGL). Adding gles libs is an easy thing, they are small and so can easily be in the default mesa_noglu derivation.

I strongly believe that with some _slight_ modification the current mesa (in master) will work fine even for wayland/weston. This currently makes everyone pull LLVM and the drivers (enableExtraFeatures is minor, splitting is the major difference).
