From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgnomeplatform: hardcode gsettings schemas
Date: Mon, 23 Mar 2020 23:54:23 +0000
Message-ID: <83245.rc396827986@nixpkgs.nixlore.dev>
In-Reply-To: <83245.patch.0ea686647faf@nixpkgs.nixlore.dev>
References: <83245@nixpkgs.nixlore.dev> <83245.patch.0ea686647faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83245#discussion_r396827986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch b/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
> @@ -0,0 +1,33 @@
> [...]
> +     QString m_gtkTheme = nullptr;
> +     QPalette *m_palette = nullptr;
> +     GSettings *m_cinnamonSettings = nullptr;
> ++    GSettingsSchemaSource *m_schema_source = nullptr;
> ++    GSettingsSchema *m_gnomeDesktopSchema = nullptr;
> +     GSettings *m_gnomeDesktopSettings = nullptr;
> ++    GSettingsSchema *m_settingsSchema = nullptr;
> +     GSettings *m_settings = nullptr;

Had to recheck how C++’s initializer lists work. Apparently, members are initialized [strictly in order](https://en.cppreference.com/w/cpp/language/initializer_list#Example) they appear in the class definition. Thankfully, we do not deal with properties of parent classes.

The order of members looks okay here so initialization should work fine.
