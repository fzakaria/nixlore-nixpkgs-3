From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WIP gscan2pdf package
Date: Thu, 08 Feb 2018 17:15:42 +0000
Message-ID: <34744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34744
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to be putting this aside for a bit but it still needs some work, so I'm posting this here till I have a PR ready.

At the moment this appears to generate a functional gscan2pdf derivation, however I would like to find a way to allow at least part, if not all of the (graphical) tests to be run. I also intend to merge the perl packages into perl packages properly instead of leaving them like this, and I need to look into whether they have any extra things I should configure, currently this is somewhat modified output of nix-generate-from-cpan.

Also I don't know if this should go into tools/graphics, or into perlPackages, or what. Though I'm leaning towards the former.

Also please send suggestions on how to improve the script in general.

If anyone wants to pick this up, please do.

default.nix:
```nix
#errors to fix?:/random todo/tocheck
#Prototype mismatch: sub Gscan2pdf::Frontend::CLI::LC_TIME: none vs () at /nix/store/lag2wra790qhlbgz7zgxrm6vaqygg792-perl-gscan2pdf-1.8.11/lib/perl5/site_perl/5.24.3/Gscan2pdf/Frontend/CLI.pm line 12. Prototype mismatch: sub Gscan2pdf::Frontend::CLI::LC_COLLATE:
#none vs () at /nix/store/lag2wra790qhlbgz7zgxrm6vaqygg792-perl-gscan2pdf-1.8.11/lib/perl5/site_perl/5.24.3/Gscan2pdf/Frontend/CLI.pm line 12. Prototype mismatch: sub Gscan2pdf::Frontend::CLI::LC_MONETARY: none vs () at
#/nix/store/lag2wra790qhlbgz7zgxrm6vaqygg792-perl-gscan2pdf-1.8.11/lib/perl5/site_perl/5.24.3/Gscan2pdf/Frontend/CLI.pm line 12. Prototype mismatch: sub Gscan2pdf::Frontend::CLI::LC_NUMERIC: none vs () at
#/nix/store/lag2wra790qhlbgz7zgxrm6vaqygg792-perl-gscan2pdf-1.8.11/lib/perl5/site_perl/5.24.3/Gscan2pdf/Frontend/CLI.pm line 12. Prototype mismatch: sub Gscan2pdf::Frontend::CLI::LC_ALL: none vs () at
#/nix/store/lag2wra790qhlbgz7zgxrm6vaqygg792-perl-gscan2pdf-1.8.11/lib/perl5/site_perl/5.24.3/Gscan2pdf/Frontend/CLI.pm line 12. Prototype mismatch: sub Gscan2pdf::Frontend::CLI::LC_MESSAGES: none vs () at
#/nix/store/lag2wra790qhlbgz7zgxrm6vaqygg792-perl-gscan2pdf-1.8.11/lib/perl5/site_perl/5.24.3/Gscan2pdf/Frontend/CLI.pm line 12.
#Prototype mismatch: sub Gscan2pdf::Frontend::CLI::LC_CTYPE: none vs () at /nix/store/lag2wra790qhlbgz7zgxrm6vaqygg792-perl-gscan2pdf-1.8.11/lib/perl5/site_perl/5.24.3/Gscan2pdf/Frontend/CLI.pm line 12.
# load icon `icons/stock-rotate-90.svg': Failed to open file 'icons/stock-rotate-90.svg': No such file or directory at /nix/store/lag2wra790qhlbgz7zgxrm6vaqygg792-perl-gscan2pdf-1.8.11/bin/gscan2pdf line 6166.
# WARN - Unable to load icon `icons/stock-rotate-180.svg': Failed to open file 'icons/stock-rotate-180.svg': No such file or directory at /nix/store/lag2wra790qhlbgz7zgxrm6vaqygg792-perl-gscan2pdf-1.8.11/bin/gscan2pdf line 6166.{buildPerlPackage,
#TODO only for build        TestPod , running tests
#gettext
# Recommends: libgtk2-ex-podviewer-perl, sane, xdg-utils, djvulibre-bin, unpaper, tesseract-ocr | gocr | cuneiform
# how to optional deps? im not sure gscan2pdf warns about missing things

{buildPerlPackage, perlPackages, fetchurl, stdenv, perl, libtiff, imagemagick, librsvg, saneBackends, saneFrontends}: let
    pname = "gscan2pdf";
    version = "1.8.11";

    supplement = import ./perlsupplement.nix {
        inherit buildPerlPackage;
        inherit perlPackages;
        inherit stdenv;
        inherit saneBackends;
        };
    perlpackages = (stdenv.lib.mapAttrsToList (n: v: v) supplement) ++ (with perlPackages; [
        Glib
        Gtk2ImageView
        LocaleGettext
        ConfigGeneral
        PerlMagick
        SetIntSpan
        ListMoreUtils
        HTMLParser
        PDFAPI2
        GooCanvas
        ProcProcessTable
        Readonly
        Log4Perl
        TryTiny
        DataUUID
        DateCalc
        SubOverride
        ]);
in
    buildPerlPackage rec {
        name = "${pname}-${version}";

        src = fetchurl {
            url = "mirror://sourceforge/${pname}/${version}/${name}.tar.xz";
            sha256 = "1dqs95b7wbhs6cqgjgrhizj479b2ya04a6prf8j45433wgmng8fl";
            };
        enableParallelBuilding = true;
        buildInputs = perlpackages ++ [ imagemagick librsvg saneBackends saneFrontends ];
        propagatedBuildInputs = [ libtiff ]; #TODO pretty sure this is the wrong way to do this
        doCheck = false; #TODO: graphical tests fail or something, would be nice to only disable those, would be nicer if they were runnable
        outputs = [ "out" ];

        meta = with stdenv.lib; {
            description = "A GUI to produce PDFs or DjVus from scanned documents";
            homepage = [ http://gscan2pdf.sourceforge.net/ ];
#           license = ;
#           platforms = ;
            maintainers = with maintainers; [ 22459 ];
            };
        }
```


perlsupplement.nix:
```nix
{buildPerlPackage, perlPackages, stdenv, saneBackends}:
with perlPackages; {
    #TODO libefilesys-df-perl check debian deps
    FilesysDf = buildPerlPackage rec {
        name = "Filesys-Df-0.92";
        src = fetchurl {
            url = "mirror://cpan/authors/id/I/IG/IGUTHRIE/${name}.tar.gz";
            sha256 = "fe89cbb427e0e05f1cd97c2dd6d3866ac6b21bc7a85734ede159bdc35479552a";
            };
        meta = { license = stdenv.lib.licenses.unknown; };
        };

    #TODO: depends, check debians deps for theese; libimage-sane-perl
    ImageSane = buildPerlPackage rec {
        name = "Image-Sane-0.14";
        src = fetchurl {
            url = "mirror://cpan/authors/id/R/RA/RATCLIFFE/${name}.tar.gz";
            sha256 = "a4b027c9b7650291f1acb0eb93861a7fc45aef4e08f6726843f174fa113c8ba5";
            };
        #TODO: depends, check debians deps for theese; libimage-sane-perl
        buildInputs = [ saneBackends ] ++ [ ExtUtilsDepends ExtUtilsPkgConfig TestRequires TryTiny ];
        propagatedBuildInputs = [ ExceptionClass Readonly ];
        meta = {
            description = "Perl extension for the SANE (Scanner Access Now Easy) Project";
            license = stdenv.lib.licenses.unknown;
            };
        };

    #TODO deps description
    Gtk2ExSimpleList = buildPerlPackage rec {
        name = "Gtk2-Ex-Simple-List-0.50";
        src = fetchurl {
            url = "mirror://cpan/authors/id/R/RM/RMCFARLA/Gtk2-Perl-Ex/${name}.tar.gz";
            sha256 = "62df53d0da396aba8e96aee06d869a77b8cf54af2ebd9df885b7aef2d5a207b5";
            };
        buildInputs = [ Glib Gtk2 Pango ];
        meta = { license = stdenv.lib.licenses.unknown; };
        };

    #TODO deps description
    Gtk2ExPodViewer = buildPerlPackage rec {
        name = "Gtk2-Ex-PodViewer-0.18";
        src = fetchurl {
            url = "mirror://cpan/authors/id/G/GB/GBROWN/${name}.tar.gz";
            sha256 = "0bb895cd6f8d0a072f466972dff38743248c68df1dec9398bd944f002dbeeb60";
            };
        buildInputs = [ Gtk2 IOstringy ];
        meta = { license = stdenv.lib.licenses.unknown; };
        };

    #TODO deps description
    IOstringy = buildPerlPackage rec {
        name = "IO-stringy-2.111";
        src = fetchurl {
            url = "mirror://cpan/authors/id/D/DS/DSKOLL/${name}.tar.gz";
            sha256 = "8c67fd6608c3c4e74f7324f1404a856c331dbf48d9deda6aaa8296ea41bf199d";
            };
        meta = { license = stdenv.lib.licenses.unknown; };
        };

    }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34744
