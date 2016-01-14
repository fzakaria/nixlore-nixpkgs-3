From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin packages get linked with two different copies of system framework, causing strange runtime errors
Date: Thu, 14 Jan 2016 03:06:39 +0000
Message-ID: <12346.c171516704@nixpkgs.nixlore.dev>
In-Reply-To: <12346@nixpkgs.nixlore.dev>
References: <12346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12346#issuecomment-171516704
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if we could abuse hooks and `propagatedBuildInputs` to make it so that any package that includes a system framework gets a magic wrapper script applied to its executables that sets `DYLD_LIBRARY_PATH` and/or `DYLD_FRAMEWORK_PATH`.
