From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add deja-dup
Date: Wed, 04 Oct 2017 12:05:41 +0000
Message-ID: <29955.c334134127@nixpkgs.nixlore.dev>
In-Reply-To: <29955@nixpkgs.nixlore.dev>
References: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-334134127
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any errors? I saw 

    Failed to execute child process “duplicity” (No such file or directory)

and after I added duplicity, it was replaced by

    Error calling StartServiceByName for org.freedesktop.PackageKit: Timeout was reached

Since PackageKit does not have a working Nix backend yet (#21230), we ought to convince deja-dup developers to allow compiling deja-dup without PackageKit. It is better idea anyway, determinism-wise.
