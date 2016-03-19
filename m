From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement `systemd.services.<name>.createDirs`
Date: Sat, 19 Mar 2016 01:58:26 +0000
Message-ID: <2189.c198614365@nixpkgs.nixlore.dev>
In-Reply-To: <2189@nixpkgs.nixlore.dev>
References: <2189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2189#issuecomment-198614365
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aragnon Why do you want to do that? If you want to do anything on a package level, you should stay inside the store. If you want to do something elaborate on a module level (like having state files for services) you can create a new user that has its own home directory. See for example how I do it [here](https://github.com/NixOS/nixpkgs/pull/13587/files#diff-2b4f916891982406e7ba22f64770337dR101), where I create a home in `/var/lib`.
