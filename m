From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeoffice: init at 966
Date: Tue, 20 Aug 2019 18:14:06 +0000
Message-ID: <67105.rc315833129@nixpkgs.nixlore.dev>
In-Reply-To: <67105.patch.760fe2226a16@nixpkgs.nixlore.dev>
References: <67105@nixpkgs.nixlore.dev> <67105.patch.760fe2226a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67105#discussion_r315833129
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/freeoffice/desktop_items.nix b/pkgs/applications/office/freeoffice/desktop_items.nix
> @@ -0,0 +1,42 @@
> [...]
> +    desktopName = "FreeOffice PlanMaker";
> +    icon = "${pname}-pml.png";
> +    categories = "Application;Office;SpreadSheet;";
> +    exec = "${pname}-planmaker %F";
> +    mimeType = "application/x-pmd;application/x-pmdx;application/x-pmv;application/excel;application/x-excel;application/x-ms-excel;application/x-msexcel;application/x-sylk;application/x-xls;application/xls;application/vnd.ms-excel;application/vnd.stardivision.calc;application/vnd.openxmlformats-officedocument.spreadsheetml.sheet;application/vnd.openxmlformats-officedocument.spreadsheetml.template;application/vnd.ms-excel.sheet.macroenabled.12;application/vnd.openxmlformats-officedocument.spreadsheetml.template;application/vnd.ms-excel.template.macroEnabled.12;application/x-dif;text/spreadsheet;text/csv;application/x-prn;application/vnd.ms-excel.sheet.binary.macroenabled.12";
> +    extraEntries = ''
> +      TryExec=${pname}-planmaker
> +      StartupWMClass=tm

Do all the apps really have the same WM_CLASS?
