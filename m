From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrim: Add service
Date: Mon, 29 May 2017 14:27:50 +0000
Message-ID: <26205.c304674099@nixpkgs.nixlore.dev>
In-Reply-To: <26205@nixpkgs.nixlore.dev>
References: <26205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26205#issuecomment-304674099
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess a note like "Note, that it won't TRIM whole SSD, but only mounted filesystems. Unused partitions and unused LVM space should be TRIMmed manually." should be added.

Personally, I use an adapted script which takes care of unallocated LVM space.
```
  periodic_fstrim = { pkgs, ... }: {
    environment.etc."lvm/lvm.conf".text = ''
      devices {
        issue_discards = 1
      }
    '';

    systemd.services.periodic_fstrim = {
      startAt = "Sun 00:00:00";
      path = with pkgs; [ utillinux lvm2 ];
      script = ''
        echo TRIMming mounted filesystems...
        time fstrim -v --all
        echo TRIMming unused LVM space...
        lvm vgs -o vg_name,vg_free_count --noheadings | while read vgname free ; do
		      vgdev="/dev/$vgname/discard"
		      if [ -e "$vgdev" ]; then
			       echo "Logical volume $vgdev does already exist." >&2
			       echo "If it is just a leftover from a previous run then remove it with:" >&2
			       echo "lvm lvremove -f \"$vgdev\"" >&2
		      elif [ "$free" -gt 0 ]; then
			       lvm lvcreate -l100%FREE -n discard "$vgname"
			       cnt=5
			       while [ $cnt -gt 0 ] && ! time lvm lvremove -f "$vgdev" ; do
				       sleep 1
				       cnt=$(($cnt-1))
			       done
			       if [ "$cnt" -eq 0 ]; then
				       echo "Could not remove logical volume $vgdev" >&2
			       fi
		      fi
        done
        echo TRIMming finished
      '';
    };
  };
```
