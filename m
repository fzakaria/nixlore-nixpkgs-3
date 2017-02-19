From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marathon: 1.3.6 -> 1.4.1
Date: Sun, 19 Feb 2017 12:42:20 +0000
Message-ID: <22935.c280916636@nixpkgs.nixlore.dev>
In-Reply-To: <22935@nixpkgs.nixlore.dev>
References: <22935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22935#issuecomment-280916636
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a more general error with building the Python bindings for Protobuf 2.6. So no program depending on this version will build OK. For example `nix-build -A pythonPackages.ddar` will result in the same error as shown in travis.

Unfortunately current Mesos doesn't work with newer protobuf versions, apparently it will in an upcoming release (maybe 1.3.0?), see [MESOS-5186](https://issues.apache.org/jira/browse/MESOS-5186) and [MESOS-6138](https://issues.apache.org/jira/browse/MESOS-6138).
