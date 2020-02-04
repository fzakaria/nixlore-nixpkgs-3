From: "DzmitrySudnik" <DzmitrySudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mesos: fix insecure Maven domain
Date: Tue, 04 Feb 2020 14:41:57 +0000
Message-ID: <78764.rc374709642@nixpkgs.nixlore.dev>
In-Reply-To: <78764@nixpkgs.nixlore.dev>
References: <78764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78764#discussion_r374709642
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/mesos/fetch-mesos-deps.sh b/pkgs/applications/networking/cluster/mesos/fetch-mesos-deps.sh
> @@ -4,7 +4,7 @@ header "fetching Apache Mesos maven repo"
>  function fetchArtifact {
>    repoPath="$1"
>    echo "Fetching $repoPath"
> -  url="http://repo.maven.apache.org/maven2/$repoPath"
> +  url="http://insecure.repo1.maven.org/maven2/$repoPath"

can you just use https and the old path?
