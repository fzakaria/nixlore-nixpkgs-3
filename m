From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Sun, 16 Oct 2016 08:08:44 +0000
Message-ID: <18729.c254033548@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-254033548
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Wow. Linking is such a complicated process. I thought you could get away with rpaths, but this install_name stuff is new to me. 
So, to sum up: the directory for the geotiff-library that gets stored inside the `gdal`-binaries  during link-time depends on the `install_name` stored inside `libgeotiff.dylib` itself.
Thank you for all those great patches!
