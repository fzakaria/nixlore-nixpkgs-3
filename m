From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] patchShebangs and cross: what tools to use?
Date: Fri, 26 Jan 2018 15:48:00 +0000
Message-ID: <33956.c360821205@nixpkgs.nixlore.dev>
In-Reply-To: <33956@nixpkgs.nixlore.dev>
References: <33956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33956#issuecomment-360821205
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As to the concrete problem with `patchShebangs`, we should do `patchBuildShebangs` and `patchRunShebangs`. It's quite easy to compute what the PATHs should be after the fact. All this will be more maintainable if we are disciplined about the `PATH` for native builds to. 

\[On a side note, I want to write an RFC whose implementation is simply reverting https://github.com/NixOS/nixpkgs/commit/469fd8983276d851c19827cd9e78a89dd53a5914. That would make force the PATH handling everywhere i wanted above.]
