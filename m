From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 28.9.1 -> 28.9.3
Date: Tue, 19 May 2020 13:05:36 +0000
Message-ID: <87868.r414423478@nixpkgs.nixlore.dev>
In-Reply-To: <87868@nixpkgs.nixlore.dev>
References: <87868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87868#pullrequestreview-414423478
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM.
* [x] Builds via OfBorg
* [ ] **Doesn't** build locally. Issue is related to my build machine, says it runs out of space (Ubuntu 18.04, not NixOS, >200 GB free, had similar issues on other succeeding builds). Approving despite this.

Error message for future reference:
```
IOError: [Errno 28] No space left on device
  
    File "/build/Pale-Moon/platform/python/mozbuild/mozbuild/mach_commands.py", line 459, in build
      monitor.finish(record_usage=status==0)
    File "/build/Pale-Moon/platform/python/mozbuild/mozbuild/controller/building.py", line 255, in finish
      self.warnings_database.save_to_file(self._warnings_path)
    File "/build/Pale-Moon/platform/python/mozbuild/mozbuild/compilation/warnings.py", line 279, in save_to_file
      self.serialize(fh)
note: build failure may have been caused by lack of free disk space
```

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
