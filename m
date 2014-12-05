From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Fri, 05 Dec 2014 16:14:06 +0000
Message-ID: <5194.c65811945@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65811945
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here's the removed file (`50-user.conf`):
```
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<fontconfig>
        <!--
            Load per-user customization files where stored on XDG Base Directory
            specification compliant places. it should be usually:
              $HOME/.config/fontconfig/conf.d
              $HOME/.config/fontconfig/fonts.conf
        -->
        <include ignore_missing="yes" prefix="xdg">fontconfig/conf.d</include>
        <include ignore_missing="yes" prefix="xdg">fontconfig/fonts.conf</include>
        <!-- the following elements will be removed in the future -->
        <include ignore_missing="yes" deprecated="yes">~/.fonts.conf.d</include>
        <include ignore_missing="yes" deprecated="yes">~/.fonts.conf</include>
</fontconfig>
```
I think we should include both of the XDG-compliant locations. It should be safe to omit the deprecated locations; those have been deprecated for two release cycles and it's been years since I've seen an application rely on them. I will update this pull request accordingly, since I have a few other fixes to make this morning.
