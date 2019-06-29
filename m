From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: Always include /run/opengl-driver(-32)/share in search path.
Date: Sat, 29 Jun 2019 08:51:45 +0000
Message-ID: <62869.c506940972@nixpkgs.nixlore.dev>
In-Reply-To: <62869@nixpkgs.nixlore.dev>
References: <62869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62869#issuecomment-506940972
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I think that if we someday find a solution for loading host libraries (I think we might, with modifications of the dynamic linker), it will almost certainly involve patching of dispatch libraries like vulkan-loader and libglvnd to put the dynamic linker into a mode where it will only look in the host filesystem and isolate the NixOS and host world. But -trying to make the search path include the host world now will just lead to more failures before we support that.
