From: "nydn" <nydn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kontact does find Kontact/Plugin service type -> empty window
Date: Mon, 21 Jan 2019 12:08:33 +0000
Message-ID: <41426.c456052683@nixpkgs.nixlore.dev>
In-Reply-To: <41426@nixpkgs.nixlore.dev>
References: <41426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41426#issuecomment-456052683
X-GitHub-Login: nydn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I explicitly stated all the packages, in my system configuration because I wasn't sure. Half of them probably doesn't need to be in there, but I haven't got the time to check all the dependencies and clean it up.
```
{ 
    ...
    systemPackages = with pkgs; with plasma5; with kdeApplications;
    [
     ...
      # KDE Apps
      akonadi
      akonadi-calendar
      akonadi-contacts
      akonadi-import-wizard
      akonadi-mime
      akonadi-notes
      akonadi-search
      akonadiconsole
      akregator
      ark
      gwenview
      kaddressbook
      kalarm
      kalarmcal
      kate
      kcalcore
      kcalutils
      kcontacts
      kdav
      kdepim-addons
      kdepim-apps-libs
      kdepim-runtime
      kdialog
      kidentitymanagement
      kldap
      kmail
      kmailtransport
      kmbox
      kmime
      kmix
      kontact
      kontactinterface
      korganizer
      konversation
      kpimtextedit
      libkdepim
      libksieve
      mailcommon
      messagelib
      pimcommon
      pim-sieve-editor
      okular
      oxygen
      oxygen-icons5
      oxygenfonts
      redshift-plasma-applet
      spectacle
      # End of KDE Apps
    ];
    ...
}
```

Strangely, I have encountered this same issue on a brand new Arch install last week and adding a New Account solved it there too.
