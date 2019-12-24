From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-settings-daemon: 3.34.1 -> 3.34.2
Date: Tue, 24 Dec 2019 01:37:12 +0000
Message-ID: <76269.r336054996@nixpkgs.nixlore.dev>
In-Reply-To: <76269@nixpkgs.nixlore.dev>
References: <76269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76269#pullrequestreview-336054996
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Changes look okay: https://ftp.gnome.org/pub/GNOME/sources/gnome-settings-daemon/3.34/gnome-settings-daemon-3.34.2.news
    - claims libgnome-desktop >= 3.34.2.1 is required but gnome-desktop was not released as a part of 3.34.2 so there was no need for 3.34.2.1.
- Builds
- GNOME VM starts successfully, did not notice any issues in the logs.
- Programs spawned by keyboard shortcuts now seem to have init as a parent:
    ![nautilus spawned by gsd 3.34.1 has `systemd --user` as a parent](https://user-images.githubusercontent.com/705123/71387695-51559580-25f5-11ea-94df-3cdf97d28673.png)
    ![nautilus spawned by gsd 3.34.2 has init as parent](https://user-images.githubusercontent.com/705123/71387706-6a5e4680-25f5-11ea-9433-a34c3f0b57a7.png)

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
