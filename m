From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: add fetchSubmodules option
Date: Fri, 18 Nov 2016 17:09:48 +0000
Message-ID: <20518.c261586077@nixpkgs.nixlore.dev>
In-Reply-To: <20518@nixpkgs.nixlore.dev>
References: <20518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20518#issuecomment-261586077
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, no, not this implementation. We can do fetchzip recursively to do this without using fetchgit. `fetchgit` feels like a regression in performance, as it can take arbitrarily long. In big-O notation, `fetchgit` takes `O(size of repo)`, whereas `fetchFromGitHub` nowadays takes `O(size of tree you request)`.
