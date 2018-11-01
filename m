From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: fractal
Date: Thu, 01 Nov 2018 14:50:53 +0000
Message-ID: <47486.c435064948@nixpkgs.nixlore.dev>
In-Reply-To: <47486@nixpkgs.nixlore.dev>
References: <47486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47486#issuecomment-435064948
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, I was waiting for hydra to build the prerequisites and then forgot to test-build the upgraded library. `gladeui-2.0` dependency (from `gnome3.glade`) is required by the glade catalog. The catalog consists of XML description and a library that provides the widgets to Glade. Since we do not want to include Glade into libhandy’s closure and splitting the catalog files into a separate output would be difficult, let’s disable the catalogue for now. Will commit a fix soon.
