From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup.jobs.* does not serialize access to the same repo
Date: Mon, 10 Dec 2018 16:48:03 +0000
Message-ID: <51778.c445885722@nixpkgs.nixlore.dev>
In-Reply-To: <51778@nixpkgs.nixlore.dev>
References: <51778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51778#issuecomment-445885722
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I don't think this should be out of scope; specifying multiple backups targeting the same repo is a common and expected use of Borg, and it's one where NixOS will currently generate unit files that just don't work reliably.

That said, for anyone else running into the same issue: setting `After = [some other backup job]` and `Type = "oneshot"` for each generated service worked fine for me. I used the following:
```
let
  name-to-service = name: {
    name = name;
    "borgbackup-job-${name}" = {
      serviceConfig.Type = "oneshot";
    };
  };
  merge-and-order-services = first: second:
    if first.name == "" then second else
      lib.attrsets.recursiveUpdate
        (first // second)
        { "borgbackup-job-${second.name}".after = ["borgbackup-job-${first.name}.service"]; };
  borg-ordering = names:
    removeAttrs
      (builtins.foldl'
        merge-and-order-services
        { name = ""; }
        (map name-to-service names))
      ["name"];
in {
  systemd.services = borg-ordering [ "first-backup" "second-backup" "third-backup" ];
}
```
Where the names passed to borg-ordering match the names you've used in `services.borgbackup.jobs.<name>`.

I suspect this will still cause problems if it takes so long to run one of your backups that the timers for earlier backups fire again; you might want to put your slowest backups first.
