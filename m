From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] you-get: init at 0.4.390
Date: Mon, 02 May 2016 05:55:34 +0000
Message-ID: <15150.c216111319@nixpkgs.nixlore.dev>
In-Reply-To: <15150@nixpkgs.nixlore.dev>
References: <15150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15150#issuecomment-216111319
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with crashing if ffmpeg isn't installed, but isn't there a way I should express the optional dependency? Something like:

```
propagatedBuildInputs = [ ] ++ optionals streaming [ ffmpeg ];
```
