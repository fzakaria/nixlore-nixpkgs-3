From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgbackup.jobs.* does not serialize access to the same repo
Date: Sun, 09 Dec 2018 12:03:05 +0000
Message-ID: <51778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51778
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`borgbackup.jobs` lets you point multiple backup jobs at the same repo, which is useful to do as it allows deduplication across backups.

However,borg does not allow concurrent access to the same repo, and the automatically generated units and scripts do nothing to take this into account. So if you configure multiple borgbackup jobs that run at the same time (or have overlapping runs more generally), all but one of them will fail.

This can be mitigated somewhat by setting different start times for different backup jobs, but if one of the jobs runs long you're still going to have a bad time.

### Steps to reproduce

```
services.borgback.jobs = {
  test1 = {
    archiveBaseName = "test1";
    repo = "/tmp/borgrepo";
    paths = [ /etc ];
    encryption.mode = "none";
    startAt = ["*-*-* 07:00:00"];
  };
  test1 = {
    archiveBaseName = "test1";
    repo = "/tmp/borgrepo";
    paths = [ /etc ];
    encryption.mode = "none";
    startAt = ["*-*-* 07:00:00"];
  };
}
```

Change `*-*-* 07:00:00` to something more convenient as needed.
At the specified time, both units will activate, but one will immediately fail with "unable to acquire lock" as the other has won the race for access to the borg-repo.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03pre161883.e85c1f58680 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre161883.e85c1f58680, nixos-17.03-17.03.1949.78e9665b48f, nixos-18.03-18.03.133381.a18112a7e8f, nixos-unstable-19.03pre161883.e85c1f58680"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51778
