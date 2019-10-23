From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdroidserver: fix gradlew-fdroid interpreter
Date: Wed, 23 Oct 2019 20:27:02 +0000
Message-ID: <71838.r306168620@nixpkgs.nixlore.dev>
In-Reply-To: <71838@nixpkgs.nixlore.dev>
References: <71838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71838#pullrequestreview-306168620
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM

seems like it could still use some love, it tries to install the gradle versions back into the store path
```
[nix-shell:~/.cache/nix-review/pr-71838]$ ./results/fdroidserver/bin/gradlew-fdroid --help
No suitable gradle version found - defaulting to 5.1.1
Downloading missing gradle version 5.1.1
/run/user/1000/tmp.Wg5t8vmICj/gradle-5.1.1-bin.zip: OK
mkdir: cannot create directory ‘./results/fdroidserver/versions/’: Read-only file system
checkdir:  cannot create extraction directory: ./results/fdroidserver/versions
           Read-only file system
mv: cannot stat './results/fdroidserver/versions/gradle-5.1.1': No such file or directory
Running ./results/fdroidserver/versions/5.1.1/bin/gradle --help
./results/fdroidserver/bin/gradlew-fdroid: line 21: ./results/fdroidserver/versions/5.1.1/bin/gradle: No such file or directory
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
