From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A derivation to merge multiple outputs
Date: Mon, 12 Mar 2018 22:23:19 +0000
Message-ID: <36883.c372482663@nixpkgs.nixlore.dev>
In-Reply-To: <36883@nixpkgs.nixlore.dev>
References: <36883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36883#issuecomment-372482663
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another alternative is `symlinkJoin`. For example:
```
fftwAll = symlinkJoin {
  name ="fftw-all";
  paths = [ fftw.dev fftw.out ];
};
```
