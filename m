From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openjpeg seems to depend on external javac even when openjpegJarSupport is false
Date: Wed, 27 May 2015 16:00:52 +0000
Message-ID: <8017.c105975974@nixpkgs.nixlore.dev>
In-Reply-To: <8017@nixpkgs.nixlore.dev>
References: <8017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8017#issuecomment-105975974
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#8019 Should fix this.  JPIP builds a java component, but the cmake script does not require `-DBUILD_JAVA=ON` for `-DBUILD_JPIP=ON`
