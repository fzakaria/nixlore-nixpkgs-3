From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Sat, 24 Nov 2018 23:25:03 +0000
Message-ID: <50218.c441403253@nixpkgs.nixlore.dev>
In-Reply-To: <50218@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#issuecomment-441403253
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo - This _should_ be pretty reliable through Bazel upgrades; the `bazel sync` command is the [newly-recommended way](https://blog.bazel.build/2018/07/09/bazel-sync-and-resolved-file.html) of doing reproducible builds, and the only other thing that could change is the `$TEST_TMPDIR` variable, which is currently [documented here](https://docs.bazel.build/versions/master/output_directories.html). Just about everything else is essentially independent of the way Bazel works. I suspect this approach is substantially more reliable than using the Bazel `--experimental_repository_resolved_file` flag, which could change at any point.

I'll try to get a NixOS test added today or tomorrow; it'll be my first one, so I'll happily take any advice!

In the mean time, do you mind kicking off another build? Looks like the Linux build failed due to disk space, which doesn't look related to this PR.
