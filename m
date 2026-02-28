From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime.denshi: init at 3.10.5
Date: Sat, 28 Feb 2026 16:20:49 +0000
Message-ID: <494341.c3977374072@nixpkgs.nixlore.dev>
In-Reply-To: <494341@nixpkgs.nixlore.dev>
References: <494341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494341#issuecomment-3977374072
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260228162049.BSvdxsvaTIdN85S92Y3iaaqGTsbpd0U5Vcvf4Le4DkQ@z>

I believe the issue might be related to a sign error on Darwin. However, I also noticed the entries "identity: -" and "notarize: false" in the `seanime-denshi/package.json`, which suggests that the signing process in electron-builder should be disabled. I'm not very familiar with Electron building on Darwin, but I agree with marking it as `platforms = electron.meta.platforms` and `broken = !stdenv.hostPlatform.isX86_64 || !stdenv.hostPlatform.isLinux`.
