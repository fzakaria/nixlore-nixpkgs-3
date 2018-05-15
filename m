From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice starts with warnings
Date: Tue, 15 May 2018 10:12:00 +0000
Message-ID: <39831.c389115768@nixpkgs.nixlore.dev>
In-Reply-To: <39831@nixpkgs.nixlore.dev>
References: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831#issuecomment-389115768
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to fix this is to write a NixOS module, which supports less environment variables. For example, only `LC_ALL`, `PAPER_SIZE` and `LANGUAGE`. This way you don't have to support all possible combinations of environment variables users might throw at your wrapped version. 

I would try to fix the error message upstream. I don't expect you to do this. I think libreoffice already works better on NixOS with your fixes than it does on some other Linux operating systems.
