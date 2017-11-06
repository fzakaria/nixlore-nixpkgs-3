From: "dimatomp" <dimatomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install OpenJFX (JavaFX for OpenJDK) and use it for development
Date: Mon, 06 Nov 2017 02:03:26 +0000
Message-ID: <16727.c342027399@nixpkgs.nixlore.dev>
In-Reply-To: <16727@nixpkgs.nixlore.dev>
References: <16727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16727#issuecomment-342027399
X-GitHub-Login: dimatomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are at least two obstacles here:
- Gradle build pipeline is not supported yet: #17342
- OpenJFX is installed by copying binaries to OpenJDK directory: in our case, it implies that one will have to merge OpenJFX and OpenJDK folders somehow (symlinks?).
