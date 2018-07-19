From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Enable new dtags in a way that works with binutils 2.30.
Date: Thu, 19 Jul 2018 03:11:58 +0000
Message-ID: <43531.c406141003@nixpkgs.nixlore.dev>
In-Reply-To: <43531@nixpkgs.nixlore.dev>
References: <43531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43531#issuecomment-406141003
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, makes sense. I double-checked patchelf documentation and it indeed states:
````
--force-rpath
    Forces the use of the obsolete DT_RPATH in the file instead of
    DT_RUNPATH. By default DT_RPATH is converted to DT_RUNPATH. 
````

The patch looks fine but it could use a commit message (including this new patchelf discovery).
