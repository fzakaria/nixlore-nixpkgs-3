From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: remove only .git folder
Date: Thu, 19 May 2016 18:05:56 +0000
Message-ID: <15469.c220405639@nixpkgs.nixlore.dev>
In-Reply-To: <15469@nixpkgs.nixlore.dev>
References: <15469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15469#issuecomment-220405639
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @vcunat 
I took a look at replacing the github fetchgits but theres another problem: fetchgit defaults to `fetchSubmodules = true`, and only 3 fetchgits set this to false. Since git-archive (and thus the github archive api) only pack the main repository without submodules we may run into problems with a mass-replace. We would have to check the repository if it contains submodules and only if it doesn't we can replace with fetchFromGitHub..

Edit: just noticed #15559 addresses this issue :clap:
