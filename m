From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enlightenment.efl: 1.21.1 -> 1.22.1
Date: Tue, 23 Apr 2019 17:22:14 +0000
Message-ID: <59543.c485896669@nixpkgs.nixlore.dev>
In-Reply-To: <59543@nixpkgs.nixlore.dev>
References: <59543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59543#issuecomment-485896669
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A local nix-review of the whole PR ended with:
```shell
builder for '/nix/store/c607qhmbxh1x5w9nackkkvfddqalf1a5-python3.7-python-efl-1.21.0.drv' failed with exit code 1; last 10 log lines:
  efl/eo/efl.eo.c: In function ‘__pyx_pf_3efl_2eo_8event_global_thaw’:
  efl/eo/efl.eo.c:1984:3: error: too many arguments to function ‘efl_event_global_thaw’
     efl_event_global_thaw(((Eo const *)efl_object_class_get()));
     ^~~~~~~~~~~~~~~~~~~~~
  In file included from /nix/store/p4z6kzani0zfcqdrnlya699hgr5hlkm7-efl-1.22.1/include/eo-1/Eo.h:216:0,
                   from efl/eo/efl.eo.c:614:
  /nix/store/p4z6kzani0zfcqdrnlya699hgr5hlkm7-efl-1.22.1/include/eo-1/efl_object.eo.h:511:12: note: declared here
   EOAPI void efl_event_global_thaw(void);
              ^~~~~~~~~~~~~~~~~~~~~
  error: command 'gcc' failed with exit status 1
[...]
3 package failed to build:
enlightenment.econnman python27Packages.pythonefl python37Packages.pythonefl
```

Let's wait for ofBorg's build results
