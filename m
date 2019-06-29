From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Show IP in login prompt (?)
Date: Sat, 29 Jun 2019 14:20:53 +0000
Message-ID: <63322.c506960445@nixpkgs.nixlore.dev>
In-Reply-To: <63322@nixpkgs.nixlore.dev>
References: <63322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63322#issuecomment-506960445
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already supported by `agetty(8)`:
```
ISSUE FILES

       The default issue file is /etc/issue. If the file exists then agetty
       also checks for /etc/issue.d directory. The directory is optional
       extension to the default issue file and content of the directory is
       printed after /etc/issue content. If the /etc/issue does not exist
       than the directory is ignored. All files with .issue extension from
       the directory are printed in version-sort order. The directory allow
       to maintain 3rd-party messages independently on the primary system
       /etc/issue file.

       The default path maybe overridden by --issue-file option. In this
       case specified path has to be file or directory and the default
       /etc/issue as well as /etc/issue.d are ignored.

       The issue files may contain certain escape codes to display the
       system name, date, time etcetera.  All escape codes consist of a
       backslash (\) immediately followed by one of the characters listed
       below.

       4 or 4{interface}
              Insert the IPv4 address of the specified network interface
              (for example: \4{eth0}).  If the interface argument is not
              specified, then select the first fully configured (UP, non-
              LOCALBACK, RUNNING) interface.  If not any configured
              interface is found, fall back to the IP address of the
              machine's hostname.
```


But there's no guarantee that DHCP has assigned an address when it runs, and the IP might change later, so you'll want to do

```
  environment.etc."issue.d/ip.issue".text = "\\4\n";
  networking.dhcpcd.runHook = "${pkgs.utillinux}/bin/agetty --reload";
```
Which works on my machine.
But this seems like an odd thing to do. Why don't you just configure a static IP?
