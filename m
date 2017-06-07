From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: init at 2.0.91373.0502
Date: Wed, 07 Jun 2017 14:03:07 +0000
Message-ID: <26446.c306804401@nixpkgs.nixlore.dev>
In-Reply-To: <26446@nixpkgs.nixlore.dev>
References: <26446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26446#issuecomment-306804401
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I just tried this, it's working for me.

I recommend renaming the executable to `zoom-us` because there already exists another package called `zoom` exposing an executable called `zoom`. Moreover, `zoom-us` was what the executable was called until `zoom-us` package was removed some weeks ago. 

Also, I recommend against just copying all of the top-level contents of the zoom sources to `$out/share`, since there's a lot of noisy garbage there. Could you create a folder `$out/share/zoom-us` instead and put all of the files in there?
