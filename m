From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: update to 1.0.1, fix&update dependencies, gtk3 support
Date: Sat, 05 Apr 2014 10:39:36 +0000
Message-ID: <2015.c39634520@nixpkgs.nixlore.dev>
In-Reply-To: <2015@nixpkgs.nixlore.dev>
References: <2015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2015#issuecomment-39634520
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at why "Could not detect a default hypervisor" happens.

When virt-manager is starting up without existing config, it tries to get a default URI from packagekit:

```
DEBUG (engine:191) Determining default libvirt URI
DEBUG (packageutils:41) No PackageKit packages to search for.
```

Since that fails, virt-manager bails out and doesn't want to try the qemu:///system uri. (stupid logic!)

The second part of the issue is that virt-manager settings are not persisted(!):

```
$ virt-manager --debug
[...]
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

So adding the connection once should have been enough, but virt-manager forgets it (and other settings) when shut down.
