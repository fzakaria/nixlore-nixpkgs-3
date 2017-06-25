From: "jamesbroadhead" <jamesbroadhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: gscan2pdf
Date: Sun, 25 Jun 2017 13:08:42 +0000
Message-ID: <26840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26840
X-GitHub-Login: jamesbroadhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gscan2pdf is probably the best scanning UI for Linux. 
https://sourceforge.net/projects/gscan2pdf/

![2007-08-07-gscan2pdf](https://user-images.githubusercontent.com/1382141/27516397-d55a7594-59b0-11e7-861f-0d1d076353f1.png)


It's written in perl/gtk, and has the following dependencies, some of which are already in perlPackages (those which are not are marked) 

## Perl Dependencies
- Config::General 2.4 
- Date::Calc 0 
- Filesys::Df 0    **not in nixpkgs**
- Glib 1.21  
- Goo::Canvas 0 
- Gtk2 1.09 
- Gtk2::Ex::Simple::List 0  **not in nixpkgs** 
- Gtk2::ImageView 0 
- Image::Magick 0   **not in nixpkgs** 
- List::MoreUtils 0 
- Locale::gettext 1.05 
- Log::Log4perl 0 
- PDF::API2 0 
- Readonly 0 
- Sane 0.05  **not in nixpkgs** 
- Set::IntSpan 1.1  
- Sub::Override 0 
- Try::Tiny 0

## Other Dependencies 

- gtkimageview
- imagemagick built with png, tiff, perl support **in nixpkgs, config unknown** 
- saneBackends
- libtiff


## Optional Depdencies 
(still important for full functionality)

- DjVu file support
-- libdjvu built with tiff support **probably in nixpkgs, not sure which package matches** 
-- imagemagick built with djvu support  **in nixpkgs, config unknown** 
- "Optical Character Recognition" (one of these)
-- tesseract built with osd & tiff support **in nixpkgs, config unknown**
-- gocr
-- ocropus,
-- cuneiform
- "scan post-processing" 
-- unpaper
- "automatic document feeder support" 
-- saneFrontends
- "sending PDFs as email attachments" 
-- xdg_utils



Here is the [gentoo ebuild](https://gpo.zugaina.org/AJAX/Ebuild/30684900/View) for context.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26840
