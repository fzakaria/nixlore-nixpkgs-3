From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Sat, 03 Aug 2019 11:54:13 +0000
Message-ID: <65802.c517918933@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-517918933
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<pre>
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/graphs/generic_graph.py", line 20678, in sage.graphs.generic_graph.GenericGraph.?
Failed example:
    G.show3d(vertex_size=0.03, edge_size=0.01, edge_size2=0.02, vertex_colors={(1,1,1): list(G)}, bgcolor=(0,0,0), color_by_label=True, iterations=200) # long time
Expected nothing
Got:
    doctest:warning
      File "/nix/store/g9yvdxvml050zhi769bzir0hhbcmjazs-sage-with-env-8.8/bin/sage-runtests", line 179, in <module>
        err = DC.run()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/control.py", line 1227, in run
        self.run_doctests()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/control.py", line 928, in run_doctests
        self.dispatcher.dispatch()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2018, in dispatch
        self.parallel_dispatch()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1915, in parallel_dispatch
        w.start()  # This might take some time
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2201, in start
        super(DocTestWorker, self).start()
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/process.py", line 130, in start
        self._popen = Popen(self)
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/forking.py", line 126, in __init__
        code = process_obj._bootstrap()
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/process.py", line 267, in _bootstrap
        self.run()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2157, in run
        task(self.options, self.outtmpfile, msgpipe, self.result_queue)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2495, in __call__
        doctests, extras = self._run(runner, options, results)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2544, in _run
        result = runner.run(test)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 879, in run
        return self._run(test, compileflags, out)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 681, in _run
        self.compile_and_execute(example, compiler, test.globs)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1113, in compile_and_execute
        exec(compiled, globs)
      File "<doctest sage.graphs.generic_graph.GenericGraph.?[4]>", line 1, in <module>
        G.show3d(vertex_size=RealNumber('0.03'), edge_size=RealNumber('0.01'), edge_size2=RealNumber('0.02'), vertex_colors={(Integer(1),Integer(1),Integer(1)): list(G)}, bgcolor=(Integer(0),Integer(0),Integer(0)), color_by_label=True, iterations=Integer(200)) # long time
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/graphs/generic_graph.py", line 20703, in show3d
        color_by_label=color_by_label, **kwds).show()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 835, in display_immediately
        plain_text, rich_output = self._rich_output_formatter(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/16636/dir_2CquqT/preview.png', see '/build/sage-home/.sage/temp/localhost/16636/tmp_9jrT8K.txt' for details
    Graphics3d Object
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/plot3d/revolution_plot3d.py", line 96, in sage.plot.plot3d.revolution_plot3d.revolution_plot3d
Failed example:
    (sur1+sur2).show()
Expected nothing
Got:
    doctest:warning
      File "/nix/store/g9yvdxvml050zhi769bzir0hhbcmjazs-sage-with-env-8.8/bin/sage-runtests", line 179, in <module>
        err = DC.run()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/control.py", line 1227, in run
        self.run_doctests()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/control.py", line 928, in run_doctests
        self.dispatcher.dispatch()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2018, in dispatch
        self.parallel_dispatch()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1915, in parallel_dispatch
        w.start()  # This might take some time
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2201, in start
        super(DocTestWorker, self).start()
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/process.py", line 130, in start
        self._popen = Popen(self)
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/forking.py", line 126, in __init__
        code = process_obj._bootstrap()
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/process.py", line 267, in _bootstrap
        self.run()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2157, in run
        task(self.options, self.outtmpfile, msgpipe, self.result_queue)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2495, in __call__
        doctests, extras = self._run(runner, options, results)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2544, in _run
        result = runner.run(test)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 879, in run
        return self._run(test, compileflags, out)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 681, in _run
        self.compile_and_execute(example, compiler, test.globs)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1113, in compile_and_execute
        exec(compiled, globs)
      File "<doctest sage.plot.plot3d.revolution_plot3d.revolution_plot3d[8]>", line 1, in <module>
        (sur1+sur2).show()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 835, in display_immediately
        plain_text, rich_output = self._rich_output_formatter(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/30828/dir__gGfXN/preview.png', see '/build/sage-home/.sage/temp/localhost/30828/tmp_EFm_qk.txt' for details
    Graphics3d Object
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/plot3d/texture.py", line 442, in sage.plot.plot3d.texture.Texture_class.jmol_str
Failed example:
    sum([dodecahedron(center=[2.5*x, 0, 0], color=(1, 0, 0, x/10)) for x in range(11)]).show(aspect_ratio=[1,1,1], frame=False, zoom=2)
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 681, in _run
        self.compile_and_execute(example, compiler, test.globs)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1113, in compile_and_execute
        exec(compiled, globs)
      File "<doctest sage.plot.plot3d.texture.Texture_class.jmol_str[3]>", line 1, in <module>
        sum([dodecahedron(center=[RealNumber('2.5')*x, Integer(0), Integer(0)], color=(Integer(1), Integer(0), Integer(0), x/Integer(10))) for x in range(Integer(11))]).show(aspect_ratio=[Integer(1),Integer(1),Integer(1)], frame=False, zoom=Integer(2))
      File "sage/plot/plot3d/base.pyx", line 1482, in sage.plot.plot3d.base.Graphics3d.show (build/cythonized/sage/plot/plot3d/base.c:19860)
        dm.display_immediately(self, **kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 835, in display_immediately
        plain_text, rich_output = self._rich_output_formatter(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 583, in _call_rich_repr
        return obj._rich_repr_(self, **rich_repr_kwds)
      File "sage/plot/plot3d/base.pyx", line 151, in sage.plot.plot3d.base.Graphics3d._rich_repr_ (build/cythonized/sage/plot/plot3d/base.c:5392)
        return self._rich_repr_jmol(**opts)
      File "sage/plot/plot3d/base.pyx", line 276, in sage.plot.plot3d.base.Graphics3d._rich_repr_jmol (build/cythonized/sage/plot/plot3d/base.c:7404)
        jdata.export_image(targetfile=preview_png, datafile=script,
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/interfaces/jmoldata.py", line 181, in export_image
        raise RuntimeError("Jmol failed to create file %s, see %s for details"%(repr(targetfile), repr(scratchout)))
    RuntimeError: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/1403/dir_KLrDLp/preview.png', see '/build/sage-home/.sage/temp/localhost/1403/tmp_mplSpA.txt' for details
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/plot3d/shapes2.py", line 111, in sage.plot.plot3d.shapes2.line3d
Failed example:
    show(t1+t2+t3+t4+t5, frame=False)
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 681, in _run
        self.compile_and_execute(example, compiler, test.globs)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1113, in compile_and_execute
        exec(compiled, globs)
      File "<doctest sage.plot.plot3d.shapes2.line3d[13]>", line 1, in <module>
        show(t1+t2+t3+t4+t5, frame=False)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/pretty_print.py", line 258, in show
        pretty_print(*args, **kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/pretty_print.py", line 229, in pretty_print
        dm.display_immediately(*args, **kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 835, in display_immediately
        plain_text, rich_output = self._rich_output_formatter(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 583, in _call_rich_repr
        return obj._rich_repr_(self, **rich_repr_kwds)
      File "sage/plot/plot3d/base.pyx", line 151, in sage.plot.plot3d.base.Graphics3d._rich_repr_ (build/cythonized/sage/plot/plot3d/base.c:5392)
        return self._rich_repr_jmol(**opts)
      File "sage/plot/plot3d/base.pyx", line 276, in sage.plot.plot3d.base.Graphics3d._rich_repr_jmol (build/cythonized/sage/plot/plot3d/base.c:7404)
        jdata.export_image(targetfile=preview_png, datafile=script,
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/interfaces/jmoldata.py", line 181, in export_image
        raise RuntimeError("Jmol failed to create file %s, see %s for details"%(repr(targetfile), repr(scratchout)))
    RuntimeError: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/532/dir_IUJGAn/preview.png', see '/build/sage-home/.sage/temp/localhost/532/tmp_1H_MWK.txt' for details
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/plot3d/shapes.pyx", line 410, in sage.plot.plot3d.shapes.Cylinder
Failed example:
    G.show(aspect_ratio=1, frame=False)
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 681, in _run
        self.compile_and_execute(example, compiler, test.globs)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1113, in compile_and_execute
        exec(compiled, globs)
      File "<doctest sage.plot.plot3d.shapes.Cylinder[8]>", line 1, in <module>
        G.show(aspect_ratio=Integer(1), frame=False)
      File "sage/plot/plot3d/base.pyx", line 1482, in sage.plot.plot3d.base.Graphics3d.show (build/cythonized/sage/plot/plot3d/base.c:19860)
        dm.display_immediately(self, **kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 835, in display_immediately
        plain_text, rich_output = self._rich_output_formatter(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 583, in _call_rich_repr
        return obj._rich_repr_(self, **rich_repr_kwds)
      File "sage/plot/plot3d/base.pyx", line 151, in sage.plot.plot3d.base.Graphics3d._rich_repr_ (build/cythonized/sage/plot/plot3d/base.c:5392)
        return self._rich_repr_jmol(**opts)
      File "sage/plot/plot3d/base.pyx", line 276, in sage.plot.plot3d.base.Graphics3d._rich_repr_jmol (build/cythonized/sage/plot/plot3d/base.c:7404)
        jdata.export_image(targetfile=preview_png, datafile=script,
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/interfaces/jmoldata.py", line 181, in export_image
        raise RuntimeError("Jmol failed to create file %s, see %s for details"%(repr(targetfile), repr(scratchout)))
    RuntimeError: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/466/dir_nHExUY/preview.png', see '/build/sage-home/.sage/temp/localhost/466/tmp_eu6_f6.txt' for details
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/plot3d/implicit_plot3d.py", line 326, in sage.plot.plot3d.implicit_plot3d.implicit_plot3d
Failed example:
    implicit_plot3d(F, (x,-6,6), (y,-6,6), (z,-6,6), color='seashell')
Expected:
    Graphics3d Object
Got:
    doctest:warning
      File "/nix/store/g9yvdxvml050zhi769bzir0hhbcmjazs-sage-with-env-8.8/bin/sage-runtests", line 179, in <module>
        err = DC.run()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/control.py", line 1227, in run
        self.run_doctests()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/control.py", line 928, in run_doctests
        self.dispatcher.dispatch()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2018, in dispatch
        self.parallel_dispatch()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1915, in parallel_dispatch
        w.start()  # This might take some time
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2201, in start
        super(DocTestWorker, self).start()
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/process.py", line 130, in start
        self._popen = Popen(self)
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/forking.py", line 126, in __init__
        code = process_obj._bootstrap()
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/process.py", line 267, in _bootstrap
        self.run()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2157, in run
        task(self.options, self.outtmpfile, msgpipe, self.result_queue)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2495, in __call__
        doctests, extras = self._run(runner, options, results)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2544, in _run
        result = runner.run(test)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 879, in run
        return self._run(test, compileflags, out)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 681, in _run
        self.compile_and_execute(example, compiler, test.globs)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1113, in compile_and_execute
        exec(compiled, globs)
      File "<doctest sage.plot.plot3d.implicit_plot3d.implicit_plot3d[52]>", line 1, in <module>
        implicit_plot3d(F, (x,-Integer(6),Integer(6)), (y,-Integer(6),Integer(6)), (z,-Integer(6),Integer(6)), color='seashell')
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 809, in displayhook
        plain_text, rich_output = self._rich_output_formatter(obj, dict())
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/26845/dir_4H0xz9/preview.png', see '/build/sage-home/.sage/temp/localhost/26845/tmp_j8XF5f.txt' for details
    Graphics3d Object
**********************************************************************
**********************************************************************
File "/nix/store/xjvgrrzr766c2hrsxfjncavbdv7cfi6i-sage-src-8.8/src/sage/plot/plot3d/implicit_plot3d.py", line 364, in sage.plot.plot3d.implicit_plot3d.implicit_plot3d
Failed example:
    implicit_plot3d(abs(x) + abs(y) + abs(z) - 1, (x,-1,1), (y,-1,1), (z,-1,1), color='olive')
Expected:
    Graphics3d Object
Got:
    doctest:warning
      File "/nix/store/g9yvdxvml050zhi769bzir0hhbcmjazs-sage-with-env-8.8/bin/sage-runtests", line 179, in <module>
        err = DC.run()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/control.py", line 1227, in run
        self.run_doctests()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/control.py", line 928, in run_doctests
        self.dispatcher.dispatch()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2018, in dispatch
        self.parallel_dispatch()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1915, in parallel_dispatch
        w.start()  # This might take some time
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2201, in start
        super(DocTestWorker, self).start()
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/process.py", line 130, in start
        self._popen = Popen(self)
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/forking.py", line 126, in __init__
        code = process_obj._bootstrap()
      File "/nix/store/9v0c8ain7p85lqxhwz1y91g7h8347jjr-python-2.7.16/lib/python2.7/multiprocessing/process.py", line 267, in _bootstrap
        self.run()
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2157, in run
        task(self.options, self.outtmpfile, msgpipe, self.result_queue)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2495, in __call__
        doctests, extras = self._run(runner, options, results)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 2544, in _run
        result = runner.run(test)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 879, in run
        return self._run(test, compileflags, out)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 681, in _run
        self.compile_and_execute(example, compiler, test.globs)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/doctest/forker.py", line 1113, in compile_and_execute
        exec(compiled, globs)
      File "<doctest sage.plot.plot3d.implicit_plot3d.implicit_plot3d[55]>", line 1, in <module>
        implicit_plot3d(abs(x) + abs(y) + abs(z) - Integer(1), (x,-Integer(1),Integer(1)), (y,-Integer(1),Integer(1)), (z,-Integer(1),Integer(1)), color='olive')
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 809, in displayhook
        plain_text, rich_output = self._rich_output_formatter(obj, dict())
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 625, in _rich_output_formatter
        rich_output = self._call_rich_repr(obj, rich_repr_kwds)
      File "/nix/store/jpwg3wippgq01qksv9r2xx6200ar33g1-python-2.7.16-env/lib/python2.7/site-packages/sage/repl/rich_output/display_manager.py", line 592, in _call_rich_repr
        RichReprWarning,
    :
    RichReprWarning: Exception in _rich_repr_ while displaying object: Jmol failed to create file '/build/sage-home/.sage/temp/localhost/26845/dir_9BzCGn/preview.png', see '/build/sage-home/.sage/temp/localhost/26845/tmp_6R4qJT.txt' for details
    Graphics3d Object
**********************************************************************
</pre>
I don't think it was possible to run out of memory (or tmpfs), judging by how much of disk cache remained in RAM.
