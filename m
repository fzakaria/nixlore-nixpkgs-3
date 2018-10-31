From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please update to vtk 8.2.0
Date: Wed, 31 Oct 2018 19:30:30 +0000
Message-ID: <49531.c434818024@nixpkgs.nixlore.dev>
In-Reply-To: <49531@nixpkgs.nixlore.dev>
References: <49531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49531#issuecomment-434818024
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating vtk is easy: https://github.com/c0deaddict/nixpkgs/commit/8cab882281338f5eb60c3575167b2155a955e41a

The trouble is updating the applications that depend on vtk. For example: [ants](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/biology/ants/default.nix). Unfortunately ants seems to break when compiling it against vtk 8.1.1:

```
In file included from /nix/store/xnq6368af0v731bw0sykdzgzbmxw36g7-vtk-8.1.1/include/vtk-8.1/vtkObject.h:46:0,
                 from /nix/store/xnq6368af0v731bw0sykdzgzbmxw36g7-vtk-8.1.1/include/vtk-8.1/vtkAlgorithm.h:36,
                 from /nix/store/xnq6368af0v731bw0sykdzgzbmxw36g7-vtk-8.1.1/include/vtk-8.1/vtkPolyDataAlgorithm.h:35,
                 from /nix/store/xnq6368af0v731bw0sykdzgzbmxw36g7-vtk-8.1.1/include/vtk-8.1/vtkAbstractPolyDataReader.h:34,
                 from /nix/store/xnq6368af0v731bw0sykdzgzbmxw36g7-vtk-8.1.1/include/vtk-8.1/vtkSTLReader.h:39,
                 from /build/source/Examples/antsSurf.cxx:9:
/nix/store/xnq6368af0v731bw0sykdzgzbmxw36g7-vtk-8.1.1/include/vtk-8.1/vtkWindowToImageFilter.h:97:3: note: declared here
   VTK_LEGACY(void SetMagnification(int));
   ^
/build/source/Examples/antsSurf.cxx: In function 'int ants::antsImageToSurface(itk::ants::CommandLineParser*)':
/build/source/Examples/antsSurf.cxx:481:13: error: 'class vtkUnsignedCharArray' has no member named 'InsertNextTupleValue'; did you mean 'InsertNextTuple'?
     colors->InsertNextTupleValue( currentColor );
             ^~~~~~~~~~~~~~~~~~~~
             InsertNextTuple
```
