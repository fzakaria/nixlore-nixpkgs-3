From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iscsiadm can't load modules, so let's update open-iscsi and patch it.
Date: Thu, 28 Apr 2016 18:56:15 +0000
Message-ID: <15060.c215527892@nixpkgs.nixlore.dev>
In-Reply-To: <15060@nixpkgs.nixlore.dev>
References: <15060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15060#issuecomment-215527892
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22 The modules are there. This PR is about iscsiadm not being able to load the module. This is because of the hardcoding of /sbin/modprobe in https://github.com/open-iscsi/open-iscsi/blob/master/usr/transport.c#L233 . This PR activates USE_KMOD above those lines.
